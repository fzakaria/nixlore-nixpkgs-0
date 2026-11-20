From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundthread: init at 0.4.0-beta
Date: Fri, 20 Nov 2026 19:35:07 +0000
Message-ID: <479100.c7048814196@nixpkgs.nixlore.dev>
In-Reply-To: <479100@nixpkgs.nixlore.dev>
References: <479100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479100#issuecomment-7048814196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux fails:

```
[13](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44319875736/job/134855783355#step:6:1115)
  soundthread> [  91% ] reimport | grabber.png
  soundthread> [  95% ] reimport | Finalizing Asset Import...
  soundthread> [ DONE ] reimport
  soundthread> 
  soundthread> [   0% ] reimport | Started (Re)Importing Assets (22 steps)
  soundthread> [   0% ] reimport | Executing post-reimport operations...
  soundthread> [ DONE ] reimport
  soundthread> 
  soundthread> ERROR: Cannot export project with preset "Linux" due to configuration errors:
  soundthread> No export template found at the expected path:
  soundthread> /build/tmp.nlb6TPRnC6/.local/share/godot/export_templates/4.7.2.stable/linux_debug.x86_64
  soundthread> No export template found at the expected path:
  soundthread> /build/tmp.nlb6TPRnC6/.local/share/godot/export_templates/4.7.2.stable/linux_release.x86_64
  soundthread> 
  soundthread>    at: _fs_changed (editor/editor_node.cpp:1401)
  soundthread> ERROR: Project export for preset "Linux" failed.
  soundthread>    at: _fs_changed (editor/editor_node.cpp:1417)
  error: Cannot build '/nix/store/ikalbjklfq6cvpm7l5dwxn4zg2433vxk-soundthread-0.4.0-beta.drv'.
```

Not sure if we need to set something or that is just not supported.
