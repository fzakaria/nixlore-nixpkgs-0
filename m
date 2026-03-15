From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Sun, 15 Mar 2026 14:48:50 +0000
Message-ID: <500021.c4063152020@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4063152020
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR I wanted to package the missing rocm-systems software so idk whether individual projects checkout is a good idea. It will be just annoying to work with. And size of non-projects and non-shared folders is small. So if this really is an issue, maybe a different abstraction so each project has its own fetch of only the relevant projects/ + shared/ files? 10 projects = 10 fetches.
