From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] avahi: Handle 5 security findings + 1 NixOS mitigation
Date: Thu, 09 Apr 2026 14:54:48 +0000
Message-ID: <508012.c4215206083@nixpkgs.nixlore.dev>
In-Reply-To: <508012@nixpkgs.nixlore.dev>
References: <508012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508012#issuecomment-4215206083
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`config.warnings` for `cfg.wideArea` should definitely be kept imo (at least until upstream patches CVE-2025-59529) and the commented-out `knownVulnerabilities` entry will probably save someone quite a bit of time in the future

I don't think `knownVulnerabilities` is needed here (the vulnerability is fixed by changing the default), but a release note would be nice - this is changing a default option, so best to leave a note / trail for people to follow
