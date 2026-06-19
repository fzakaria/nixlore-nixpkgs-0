From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.ms-python.vscode-python-envs.src
Date: Fri, 19 Jun 2026 08:35:32 +0000
Message-ID: <533228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533228
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A vscode-extensions.ms-python.vscode-python-envs.src

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
checking outputs of '/nix/store/jnhb13w56ihf8112mych8f7dxwvvibsn-ms-python-vscode-python-envs.vsix.drv'...
structuredAttrs is enabled

trying https://ms-python.gallery.vsassets.io/_apis/public/gallery/publisher/ms-python/extension/vscode-python-envs/1.33.2026051501/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 12.05M 100 12.05M   0      0  5.31M      0   00:02   00:02          4.83M
note: keeping build directory "/nix/var/nix/builds/nix-16419-2819807737/build"
error: hash mismatch in fixed-output derivation '/nix/store/jnhb13w56ihf8112mych8f7dxwvvibsn-ms-python-vscode-python-envs.vsix.drv':
         specified: sha256-V5anlwzLt0V08HsO6TCBIUPD3VPhyohg7YnSc/1++GE=
            got:    sha256-V1JTjJo2dMfkZKxg0unQTCY2IxVEQ61Q6HuvrnBXkOM=
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.3e41b24`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/j2r11kxv91yl5xqppy3vy84klwxjbz1i-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533228
