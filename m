From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.7.2 -> 0.7.6
Date: Sun, 08 Nov 2026 02:04:06 +0000
Message-ID: <581441.r5816044344@nixpkgs.nixlore.dev>
In-Reply-To: <581441@nixpkgs.nixlore.dev>
References: <581441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581441#pullrequestreview-5816044344
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not a nix issue, but getting this when mapping second analog stick:

```
Traceback (most recent call last):
  File "/nix/store/ys8f184mr38hbndv7v2in0lipg6p7n3w-sc-controller-1.0.8/lib/python3.14/site-packages/scc/gui/creg/dialog.py", line 722, in on_mnuStickPress_activate
    self._grabber = InputGrabber(self, getattr(SCButtons, mnuStick._what), text=_("Press stick or button..."))
                                       ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: type object 'SCButtons' has no attribute 'RSTICK'
```

App doesn't respect GTK theming compared to what's in unstable, but again, not a nix problem.

Otherwise, seems to work properly. Think the app is just a mess now.
