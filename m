From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: fails processing mails
Date: Sun, 24 Aug 2025 16:01:29 +0000
Message-ID: <436513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436513
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When processing mails from the eml format to pdf the conversion fails.    
The Gotenberg Server has been activated with the paperless option `configureTika` which should configure tika and gotenberg.    
But it always fails to process the mails.

### Steps to reproduce

[paperless.txt](https://github.com/user-attachments/files/21957795/paperless.txt)

### Expected behaviour

Conversion from mail to pdf

### Screenshots

_No response_

### Relevant log output

```console
Aug 24 17:48:11 alpha gotenberg[718985]: {"level":"error","ts":1756050491.5094733,"logger":"api","msg":"convert HTML to PDF: convert to PDF: process first start: start process: run exec allocator: websocket url timeout reached","log_type":"access","trace":"b85e5d0e-2dd6-48b5-8e9f-81d3d8300296","remote_ip":"::1","host":"localhost:3000","uri":"/forms/chromium/convert/html","method":"POST","path":"/forms/chromium/convert/html","referer":"","user_agent":"gotenberg-client/0.9.0","status":500,"latency":20017794238,"latency_human":"20.017794238s","bytes_in":16958,"bytes_out":21}
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250823.b1b3291`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/x2k3b38vdbrpxsf262lpwlmpf8nggbxj-source`

### Notify maintainers

@leona
@SuperSandro2000 
@erikarvstedt
@atemu
@theuni

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436513
