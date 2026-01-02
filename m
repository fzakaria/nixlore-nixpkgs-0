From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud32: AppAPI does not work
Date: Fri, 02 Jan 2026 12:35:28 +0000
Message-ID: <476226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476226
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Using the nextcloud service with nextcloud32 i have the following error on the admin panel:

```
    AppAPI deploy daemon
    AppAPI default deploy daemon is not set. Please register a default deploy daemon in the settings to install External Apps (Ex-Apps).
```

This seems to relate to the issue that for example the context_chat_backend is not working:
```
 Error during request to Context Chat Backend (ExApp): ExApp `context_chat_backend`  
   not found         
```

as it probably would be deployed as a docker container.

### Steps to reproduce

- Setup nextcloud as described in the wiki
- Look in the admin panel

### Expected behaviour

Solution/workaraound to run the ExApp Backend is defined

### Screenshots

_No response_

### Relevant log output

```console
In LangRopeService.php line 74:
                                                                                      
  Error during request to Context Chat Backend (ExApp): ExApp `context_chat_backend`  
   not found
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-4-pve, NixOS, 26.05 (Yarara), 26.05pre919991.cad22e7d996a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ricxl8ir2gagb2ys4lhzgqrkcanvzsj7-nixos/nixos`

running as nixos-lxc container on proxmox.

### Notify maintainers

@bachp @britter @dotlambda @Ma27 @provokateurin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476226
