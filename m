From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Tue, 19 May 2026 13:49:09 +0000
Message-ID: <521733.c4488409470@nixpkgs.nixlore.dev>
In-Reply-To: <521733@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#issuecomment-4488409470
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz These would be valid criticisms if you had actually tested them yourself! It hurts me that this is not obvious, but I did not assemble a PR for this game towards the end of breaking everything(so yes I did test it)?

I don't know where you developed your insight that the shell script was required, but I assure you, either this, or using a symlink, would accomplish the task of changing the launch location of the binary to within the bundle.

Below is a minimal example. I also recorded a full, end-to-end build.
https://github.com/user-attachments/assets/35bd1709-ec7f-497a-85f9-ff16c94ed318

Please act with more tact!
