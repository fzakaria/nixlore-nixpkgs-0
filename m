From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rassumfrassum: init at 0.3.3
Date: Tue, 13 Jan 2026 08:32:17 +0000
Message-ID: <470255.c3742827798@nixpkgs.nixlore.dev>
In-Reply-To: <470255@nixpkgs.nixlore.dev>
References: <470255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470255#issuecomment-3742827798
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually just increasing the global timeout (which is 10 secs now actually) is not enough, there are various other timeouts in specific flows that need increasing too, so my quick 10-minute stab at this was not sufficient...
