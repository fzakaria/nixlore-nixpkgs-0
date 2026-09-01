From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Tue, 01 Sep 2026 20:35:27 +0000
Message-ID: <548899.rc3908204109@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.f52c54933a30@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.f52c54933a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3908204109
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -84,6 +84,8 @@
>  
>  - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
>  
> +- [Loops](https://joinloops.org), web application for federated short video sharing. Available at [services.loops](options.html#opt-services.loops.enable).

```suggestion
- [Loops](https://joinloops.org), web application for federated short video sharing. Available at [services.loops-server](#opt-services.loops-server.enable).
```
