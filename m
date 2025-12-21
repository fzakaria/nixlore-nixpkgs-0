From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sun, 21 Dec 2025 17:20:54 +0000
Message-ID: <472761.c3679113900@nixpkgs.nixlore.dev>
In-Reply-To: <472761@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#issuecomment-3679113900
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM test acts as an example that can be reused in production, thats why I thought mybe just leave it in as `useIFD = false` such that people can switch it. but jeah no idea.
The documentation describes exactly this setup.

I dont know a better idea except using the NixOS/nix image from dockerhub which is tricky to get right to include actual store paths in the DB inside the image, so although the test works cause it does not fully test everything, its was not used and tested like that so I thought: jeah lets vendor it, cause IFD dos not allow me to do otherwise? or there might be a better solution.
