From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Tue, 30 Sep 2025 14:05:24 +0000
Message-ID: <445583.c3352361930@nixpkgs.nixlore.dev>
In-Reply-To: <445583@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#issuecomment-3352361930
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sharing the information.

>Are you sure your NixOS system is running wayland?

Yes, it is:

```console
> echo $XDG_SESSION_TYPE
wayland
```

>gnome doesn't want to play nice with everybody else:

I did not find the issues during my debugging. I agree; those threads seem to describe the same problems. :+1: 

> `ringboard config x11 --auto-paste false`

Thank you for clearly writing out the steps. After I added the new X11 config and restarted the service, `Shift+Insert` works :pray:
