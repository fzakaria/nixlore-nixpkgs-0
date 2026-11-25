From: "Daaboulex" <Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use upstream Vulkan layer names
Date: Wed, 25 Nov 2026 00:23:28 +0000
Message-ID: <592721.c7148459639@nixpkgs.nixlore.dev>
In-Reply-To: <592721@nixpkgs.nixlore.dev>
References: <592721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592721#issuecomment-7148459639
X-GitHub-Login: Daaboulex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The goverlay failure is not caused by this PR, it's because I've configured the following in my NixOS config:
> 
> ```nix
> nix = {
>   daemonCPUSchedPolicy = "idle";
>   daemonIOSchedClass = "idle";
> }
> ```
> 
> (I'm assuming the same is true for @Daaboulex with their run of nixpkgs-review?)

Thanks, Kira, for the very quick review and merge! I completely understand about the AI tool use. It's my first time, and I wanted to go through the whole process properly without letting things slide by, so I really appreciate your help.

After looking into it, my build issue had the same cause: I'm using ananicy-cpp, which also puts the nix daemon's CPU and IO scheduling on idle. The changelog part was probably on me too, I wasn't really sure what to look for in it, so it makes sense that it slipped past. Next time I'll be a bit more careful and see how I can help.

Once again, thanks a lot!
