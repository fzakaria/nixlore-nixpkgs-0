From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Emanuele 'Lele' Calo to maintainer list
Date: Tue, 09 Dec 2025 09:48:48 +0000
Message-ID: <469131.r3556440981@nixpkgs.nixlore.dev>
In-Reply-To: <469131@nixpkgs.nixlore.dev>
References: <469131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469131#pullrequestreview-3556440981
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR.

Generally speaking, maintainers in Nixpkgs are expected to... maintain Nixpkgs. If you're solely adding your maintainer entry just to use it in a third-party project, you would be better served by adding your information to the third-party flake inline, like so:

```nix
stdenv.mkDerivation {
  /* ... */
  meta.maintainers = [ { email = "emanuele.lele.calo@gmail.com"; github = "eldios"; githubId = 483767; name = "Emanuele 'Lele' Calo"; } ];
}
