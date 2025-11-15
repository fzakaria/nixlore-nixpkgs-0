From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sonic-pi: crashes on first entry of tutorial: terminate called after throwing an instance of 'std::runtime_error'
Date: Sat, 15 Nov 2025 17:12:24 +0000
Message-ID: <461979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461979
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when I try to run the first example from the tutorial, the program crashes

### Steps to reproduce

nix run nixpkgs#sonic-pi

then copy/paste the first example from the tutorial:

```
live_loop :flibble do
  sample :bd_haus, rate: 1
  sleep 0.5
end 
```

and hit play

### Expected behaviour

no crash

### Screenshots

_No response_

### Relevant log output

```console
nix run .#sonic-pi
Starting Sonic Pi...
                                ╘
                         ─       ╛▒╛
                          ▐╫       ▄█├
                   ─╟╛      █▄      ╪▓▀
         ╓┤┤┤┤┤┤┤┤┤  ╩▌      ██      ▀▓▌
          ▐▒   ╬▒     ╟▓╘    ─▓█      ▓▓├
          ▒╫   ▒╪      ▓█     ▓▓─     ▓▓▄
         ╒▒─  │▒       ▓█     ▓▓     ─▓▓─
         ╬▒   ▄▒ ╒    ╪▓═    ╬▓╬     ▌▓▄
         ╥╒   ╦╥     ╕█╒    ╙▓▐     ▄▓╫
                    ▐╩     ▒▒      ▀▀
                         ╒╪      ▐▄

       _____             __        ____  __
      / ___/____  ____  /_/____   / __ \/_/
      \__ \/ __ \/ __ \/ / ___/  / /_/ / /
     ___/ / /_/ / / / / / /__   / ____/ /
    /____/\____/_/ /_/_/\___/  /_/   /_/

   The Live Coding Music Synth for Everyone

            http://sonic-pi.net

Shortcut file not found, using default shortcuts.
qt.qpa.wayland.textinput: virtual void QtWaylandClient::QWaylandTextInputv3::enableSurface(wl_surface*) Try to enable surface 0x565359a3f6c0 with focusing surface 0x56535a6a3700
qt.qpa.wayland.textinput: virtual void QtWaylandClient::QWaylandTextInputv3::disableSurface(wl_surface*) Try to disable surface 0x56535a6a3700 with focusing surface 0x565359a3f6c0
failed to link ports: File exists
failed to link ports: File exists
terminate called after throwing an instance of 'std::runtime_error'
  what():  Cannot connect to shared memory
/nix/store/lisc0z16xawxn47mdh3xvqi7xrbiax8l-sonic-pi-4.6.0/bin/.sonic-pi-wrapped: line 18: 504560 Aborted                    (core dumped) $DIR/../app/build/gui/sonic-pi
```

### Additional context

I just thought I would try some live coding music after a cool video I saw.

I dont know anything about the ecosystem, gemini told me about
- supercollider
- Sonic Pi
- orca 

I gave up on supercollider because it appeared I would need to read the doc (client/server model) while sonic-pi looked very userfriendly with a tutorial on startup. 
I am ok to try other software (I accept recommendation) but sonic-pi really seemed great to start with.
I am running pure wayland if that helps (but the GUI launches fine so I would be surprised that's it).




### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251113.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.3`
 - nixpkgs: `/home/teto/nixpkgs`

### Notify maintainers

@Phlogistique       @kamilchm       @c0deaddict       @sohalt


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
GitHub: https://github.com/NixOS/nixpkgs/issues/461979
