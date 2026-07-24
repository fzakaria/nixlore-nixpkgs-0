From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Fri, 24 Jul 2026 15:37:49 +0000
Message-ID: <545231.c5071620588@nixpkgs.nixlore.dev>
In-Reply-To: <545231@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#issuecomment-5071620588
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, also you need to run `sudo rm -rf /var/lib/dms-greeter/` if you switch to the standalone greeter package. Else loading the cache will fail.
