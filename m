From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 19 May 2026 20:11:44 +0000
Message-ID: <521460.c4491631283@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#issuecomment-4491631283
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The git commit history looks mostly good, please squash all commits into one for the addition of the new package.
> 
> You ticked `Module addition: when adding a new NixOS module` in the PR template, is a module required/planned for this application?
> 
> A somewhat open question for me is also why you decided to use the AppImage as base for package and not the upstream source?

The tick for the 'Module addition' was accidental as I misunderstood it/misread it when I originally filled it out, I will fix that now.

I used the appimage instead of the source because when trying to package it from source (it's a yarn package) I kept running into issues of hashes being incorrect for a required dependancy, which at least to seem after digging through things seemed to be stemming from the yarn.lock file of the available source code and the dependancy it was fetching, in which it didnt seem that there was anything I personally would've been able to do about it without directly modifying the source code instead of fetching it, which wasn't feasible from what I understood.
