From: "AllanBlanchard" <AllanBlanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Tue, 09 Dec 2025 07:27:12 +0000
Message-ID: <467858.c3630755021@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3630755021
X-GitHub-Login: AllanBlanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if some of your colleagues working on Frama-C have the required nix know-how, please let them know that they could also contribute to nixpkgs. Thanks.

I am the one who knows the most about our Nix packages in fact. However, I know only what's necessary for me to make all of this run. Reason why I do not exactly understand what you mentioned earlier about findlib. I can cleanup the current file to remove aspects related to our CI. Although, I think that there are useful not only for CI but also for users (typically, what we do about the GCC prefix mangling in tests is somewhat useful for users).

> Looks like that “anubis” prevents the correct downloading of the source artifact…

Can you try again? We faced a problem with a crawler killing our server recently so we added securities to avoid that but it was a bit of trial and error to setup Anubis. If it fails, I'll need some additional information:
- how is the source collected? (wget, curl, other ...) Normally, wget and curl should not be blocked by Anubis,
- what the IP that tried to obtain the artifact? (so that we can have a look to the logs).
