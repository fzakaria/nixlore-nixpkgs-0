From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Fri, 17 Oct 2025 09:22:18 +0000
Message-ID: <450151.c3414604255@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3414604255
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we still want to modify the scripts, as it ensures reproducible dependencies, but ~patching out the completely useless path sanitation seems quite reasonable to me.~
> 
> Now that I think about it this may be a security protection. Let’s just modify the wrappers.

@adamcstephens 
Hi, would you be able to look at the PR/diff once more?
