From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: clarify that root commands need a login shell
Date: Thu, 02 Jul 2026 14:34:07 +0000
Message-ID: <534690.rc3513871898@nixpkgs.nixlore.dev>
In-Reply-To: <534690.patch.e209c156788e@nixpkgs.nixlore.dev>
References: <534690@nixpkgs.nixlore.dev> <534690.patch.e209c156788e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534690#discussion_r3513871898
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
> @@ -42,7 +42,8 @@ When you first install NixOS, you're automatically subscribed to the
>  NixOS channel that corresponds to your installation source. For
>  instance, if you installed from a 26.05 ISO, you will be subscribed to
>  the `nixos-26.05` channel. To see which NixOS channel you're subscribed
> -to, run the following as root:
> +to, run the following as root in a login shell (see the note below on

Can we make the commands below more reliable without explaining sudo and login shells? 
For example give the reader a command that works  90% of the time. Then after the command explain why you did it that way, the remaining 10% will find how it works equivalently on their system, and most readers will thank you because they have less stuff to read through. 

Try to apply this mental model:

Prose before commands, mandatory reading, ideally zero. Commands should just work.
Prose after commands explain why it was done that way.
