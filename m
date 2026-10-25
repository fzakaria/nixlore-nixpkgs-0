From: "Zragnyyl" <Zragnyyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gparted fails to open
Date: Sun, 25 Oct 2026 19:14:27 +0000
Message-ID: <578944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578944
X-GitHub-Login: Zragnyyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

gparted wont open
i have to use plexec to open it

### Steps to reproduce

 dude i dont know i just installed it normally the intended way you would do on nixos and it doesnt open

### Minimal reproducer

```nix

```

### Expected behaviour

that gparted would open

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

the command and its output

[zrag@nixos:~]$ pkexec env DISPLAY="$DISPLAY" XAUTHORITY="$XAUTHORITY" gparted
GParted 1.8.1
configuration (none)
libparted 3.7
blkid from util-linux 2.42.2  (libblkid 2.42.2, 16-Jun-2026)

** (gpartedbin:47405): WARNING **: 13:12:18.333: AT-SPI: Could not obtain desktop path or name


** (gpartedbin:47405): WARNING **: 13:12:18.338: atk-bridge: GetRegisteredEvents returned message with unknown signature

** (gpartedbin:47405): WARNING **: 13:12:18.338: atk-bridge: get_device_events_reply: unknown signature

this command does work to open gparted


also, when i try opening gparted in another way e.g, terminal (typing just gparted), start menu
it asks me for authentication as the super user and i put my psw in loads for a sec then closes/nothing happens

im also on kde



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.05 (Yarara), 26.05.9592.21a67dc47014`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-hardware"`
 - nixpkgs: `/nix/store/a2f1kmyff3b2nkbnv49b94df8wmnkiy3-nixos-26.05/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

i guess sort of maybe its just me that sucks at nixos idk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578944
