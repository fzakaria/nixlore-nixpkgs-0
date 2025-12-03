From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Wed, 03 Dec 2025 15:08:38 +0000
Message-ID: <464965.c3607320738@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3607320738
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks better, but is at the issue I was trying to resolve locally (been busy so haven't had time to work on it) with the selfservice process and redirects / webkit stuff. 

```bash
./result/bin/selfservice
WaylandCompositor requires eglBindWaylandDisplayWL, eglUnbindWaylandDisplayWL and eglQueryWaylandBuffer.
Nested Wayland compositor could not initialize EGL

** (selfservice:4078408): ERROR **: 09:06:45.274: Unable to spawn a new child process: Failed to spawn child process “/usr/lib/x86_64-linux-gnu/webkit2gtk-4.0/WebKitNetworkProcess” (No such file or directory)
zsh: trace trap (core dumped)  ./result/bin/selfservice
```

I just realized I was making the changes on this branch and deleted it to fetch the latest version. I think I had a change for NIX_REDIRECTS but then would get an empty window showing and the actual login page wouldn't load.
