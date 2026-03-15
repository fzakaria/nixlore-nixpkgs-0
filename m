From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Sun, 15 Mar 2026 19:50:17 +0000
Message-ID: <498518.c4063764941@nixpkgs.nixlore.dev>
In-Reply-To: <498518@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#issuecomment-4063764941
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current X11 issue on running the GUI:
```
[ERROR] Exiting because of error: WGPU error: Failed to create surface for any enabled backend: {}
Error: Wgpu(CreateSurfaceError(CreateSurfaceError { inner: Hal(FailedToCreateSurfaceForAnyBackend({})) }))
```
Will need to continue troubleshooting later.

EDIT: This seems to have been caused by faulty Vulkan on the tester's machine, so all should be good to go now.
