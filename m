From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradia: quick color selector not working in v1.9.0
Date: Fri, 22 Aug 2025 21:07:27 +0000
Message-ID: <435982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435982
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The quick color selector does not seem to be working (at least not for me).
I noticed it when looking at the v1.10.0 update. You basically cannot use any of the annotation tools*.

For v1.9.0 only the predefined colors don't work (the corresponding buttons are also transparent), for v1.10.0 (not in nixpkgs) even these don't work.

* as far as I can "see", the problem is only that the color selection is not working so it defaults to transparent with annotations are not visible but there.

### Steps to reproduce

Open gradia with a screenhot and try to use an annotation tool like the pencil.

### Expected behaviour

it should 1. show the colors and 2. the annotations should be visible on the screen.

### Screenshots


https://github.com/user-attachments/assets/d4f4a99a-56de-49ff-9def-1f912d13c80b

### Relevant log output

```console
I don't know whether it is relevant, we already saw this log some versions before and it doesn't show in v1.9.0


Traceback (most recent call last):
  File "/nix/store/k8am9v3vidh21f10rrk97zn1zddg0x53-gradia-1.10.0/share/gradia/gradia/overlay/drawing_overlay.py", line 573, in _on_draw
    action.draw(cr, self._image_to_widget_coords, scale)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/k8am9v3vidh21f10rrk97zn1zddg0x53-gradia-1.10.0/share/gradia/gradia/overlay/drawing_actions.py", line 124, in draw
    cr.set_source_rgba(*self.color)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
TypeError: Context.set_source_rgba() argument after * must be an iterable, not RGBA
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250808.fc756aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/yxybxd4lwf7maqdq78v6qw6pb1vkqbdv-source`

### Notify maintainers

@Cameo007 @Henry-Hiles 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435982
