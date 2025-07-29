From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryujinx: remove; ryubing: remove
Date: Tue, 29 Jul 2025 15:55:15 +0000
Message-ID: <425950.c3133129999@nixpkgs.nixlore.dev>
In-Reply-To: <425950@nixpkgs.nixlore.dev>
References: <425950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425950#issuecomment-3133129999
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Removal of ryujinx with an alias to ryubing on grounds of non-maintenance
> 2. Preventing the source and build of ryubing from being cached [...]

I can agree to these changes. The grounds for `2.` would only be for our convenience or a gesture of good faith.

> Providing links to download copyright infringing material (as decided by Nintendo) should also be a concern.

There is no legal determination on Nintendo's claim. If Nintendo's _opinion_ was the only thing that mattered we'd also have to remove dolphin because they hold an identical position against dolphin.

I hold the same opinion as Dolphin and their legal council (from the article you linked):

> We have a very strong argument that Dolphin is **not** primarily designed or produced for the purpose of circumventing protection. Dolphin is designed to recreate the GameCube and Wii hardware as software, and to provide the means for a user to interact with this emulated environment. Only an incredibly tiny portion of our code is actually related to circumvention.
> ...
> ...
> Considering that only a small fraction of what we do involves circumvention, we think that the claim that we are "primarily for circumvention" is a reach. We do not believe this angle would be successful in a US courtroom, if it were ever to come to that. ... Of particular note for Dolphin is the reverse engineering exemption in [17 U.S.C. § 1201(f)](https://www.law.cornell.edu/uscode/text/17/1201#e) ...

Until either Nintendo validates their opinion in a court of law, or directly file a DMCA notice with the NixOS Foundation/nixpkgs we don't **have** to do anything.
The latter is very unlikely when they'd DMCA google to get the website & vcs removed from search results long before bothering with nixpkgs.

---

> I have sent an email to admins [at] flathub [dot] org requesting the removal of Ryubing.

I mostly meant to reach out to flathub regarding other cases you're aware of. I'm not aware of any major differences in nixpkgs or flathub's approaches in "app distribution".
