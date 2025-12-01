From: "schromp" <schromp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 0.10.1 -> 0.11.1
Date: Mon, 01 Dec 2025 21:05:35 +0000
Message-ID: <466159.c3598835234@nixpkgs.nixlore.dev>
In-Reply-To: <466159@nixpkgs.nixlore.dev>
References: <466159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466159#issuecomment-3598835234
X-GitHub-Login: schromp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ill look into making an upstream change so this patch isnt necesarry anymore
> 
> this change was [actually already made](https://github.com/deadlock-mod-manager/deadlock-mod-manager/pull/146), an issue was opened for it when this package was first being added.
> 
> it uses a cli flag, the package just needs a wrapper to set it

Ah i didnt find that for some reason...

Anyways heres a commit which adds the cli flag for that. I dont think i can push to this pr (or atleast i couldnt figure out how)
https://github.com/schromp/nixpkgs/commit/4e51461d618471fbc055579df4dcfc9b49f70ea4
