From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mise: 2026.10.3 -> 2026.10.14
Date: Sun, 18 Oct 2026 19:49:54 +0000
Message-ID: <574454.c6254373895@nixpkgs.nixlore.dev>
In-Reply-To: <574454@nixpkgs.nixlore.dev>
References: <574454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574454#issuecomment-6254373895
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might need to patch these tests with hardcoded paths.

- `toolset::running::tests::finds_a_process_by_its_executable`
- `toolset::running::tests::finds_a_process_through_a_symlinked_install_path`
- `toolset::running::tests::matches_whole_path_components`
- `file::tests::links::un_dmg_detaches_image_left_attached_by_interrupted_run`
