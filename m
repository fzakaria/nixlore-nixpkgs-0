From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdktf-cli: disable versionCheckHook on darwin
Date: Fri, 28 Nov 2025 15:00:48 +0000
Message-ID: <465947.c3589638444@nixpkgs.nixlore.dev>
In-Reply-To: <465947@nixpkgs.nixlore.dev>
References: <465947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465947#issuecomment-3589638444
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't cause the build to fail, but presumably something wasn't right, as it didn't give an error when the version was being returned as 0.0.0.
