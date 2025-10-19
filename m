From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evcc: setting git commit breaks the link to release notes
Date: Sun, 19 Oct 2025 22:06:26 +0000
Message-ID: <453624.c3419996531@nixpkgs.nixlore.dev>
In-Reply-To: <453624@nixpkgs.nixlore.dev>
References: <453624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453624#issuecomment-3419996531
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a proper commit reference, because we don't fetch a git tree. We can probably patch the URL though to look at tags/releases instead.
