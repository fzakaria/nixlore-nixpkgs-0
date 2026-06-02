From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epifaster: init at 1.0
Date: Tue, 02 Jun 2026 23:56:19 +0000
Message-ID: <526465.r4414428586@nixpkgs.nixlore.dev>
In-Reply-To: <526465@nixpkgs.nixlore.dev>
References: <526465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526465#pullrequestreview-4414428586
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Lukas, follow epitech student here (tek3) :D

Our guidelines on [adding a package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) indicate a few criteria for a package to be added into nixpks. One of which is the following:
> *How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.*

I dont think enough people will be using this as it is restricted to the use of Epitech students, not many of them took the Nix path (unfortunately).

For the pedagogical value, I kept my previous changes requests, but i want to let you know that it would be preferable for you to ship a flake upstream so that people can run it with `nix run github:/EpiSDK/EpiFaster`
