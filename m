From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ankiAddons.image-occlusion-enhanced: init at version 1.4.0
Date: Mon, 08 Dec 2025 21:47:20 +0000
Message-ID: <468582.c3629137615@nixpkgs.nixlore.dev>
In-Reply-To: <468582@nixpkgs.nixlore.dev>
References: <468582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468582#issuecomment-3629137615
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JuneStepp How do I sync my fork with the official repo? I've run `git fetch upstream` and fixed all the merge conflicts, but when I run `git push` I get the following error:
```
Enumerating objects: 121938, done.
Counting objects: 100% (74379/74379), done.
Delta compression using up to 16 threads
Compressing objects: 100% (17540/17540), done.
Writing objects: 100% (27463/27463), 22.36 MiB | 6.58 MiB/s, done.
Total 27463 (delta 4447), reused 23758 (delta 780), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (4447/4447), completed with 3660 local objects.
To https://github.com/dastarruer/nixpkgs
 ! [remote rejected]           master -> master (refusing to allow an OAuth App to create or update workflow `.github/workflows/README.md` without `workflow` scope)
error: failed to push some refs to 'https://github.com/dastarruer/nixpkgs'
```
