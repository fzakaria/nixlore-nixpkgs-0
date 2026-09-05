From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich Locked Assets Remain Readable Through Albums and Shared Links
Date: Sat, 05 Sep 2026 11:20:24 +0000
Message-ID: <559273.c5551413595@nixpkgs.nixlore.dev>
In-Reply-To: <559273@nixpkgs.nixlore.dev>
References: <559273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559273#issuecomment-5551413595
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not even sure this is a vulnerability worth worrying about for us, I wouldn't describe this as "high" even though that's what the CVSS score ends up as.

I fully agree with Sandro in https://github.com/immich-app/immich/issues/29526#issuecomment-5550522632

Afaict this is not fixed in the 3.2.0 release candidates, at least the issue is still opened and there is no mention of it in the changelogs (embargo?). There doesn't seem to be anything we can do other than adding `knownVulnerabilities` to unstable too, which I think would be stupid for this particular "vulnerability".
