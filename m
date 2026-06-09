From: "lukas-mertens" <lukas-mertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpi-imager: Startup failure on 26.05, x86_64-linux
Date: Tue, 09 Jun 2026 07:11:20 +0000
Message-ID: <529793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529793
X-GitHub-Login: lukas-mertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Startup fails with 

```
Platform: Linux 7.0.10 (x86_64)
Text scale factor: 1
Not running with elevated privileges - device access may fail
libcurl initialized globally
CacheManager initialized with background thread
Detected total system memory: 128088 MB on "Linux"
Optimal async queue depth: 256 (available: 13535 MB, budget: 2030 MB, block size: 1024 KB, baseline: 256 )
FileOperations log callback installed
Starting background cache operations
Starting background drive list polling
Registered D-Bus service for URI callbacks
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qt.qml.propertyCache.append: Member contentData of the object BaseDialog_QMLTYPE_21 overrides a member of the base object. Consider renaming it or adding final or override specifier
qt.qml.propertyCache.append: Member enabled of the object ImOptionButton_QMLTYPE_104 overrides a member of the base object. Consider renaming it or adding final or override specifier
qt.qml.propertyCache.append: Member enabled of the object ImPasswordField_QMLTYPE_129 overrides a member of the base object. Consider renaming it or adding final or override specifier
QQmlApplicationEngine failed to load component
qrc:/qt/qml/RpiImager/main.qml:107:9: Type WizardContainer unavailable
qrc:/qt/qml/RpiImager/wizard/WizardContainer.qml:1155:9: Type WritingStep unavailable
qrc:/qt/qml/RpiImager/wizard/WritingStep.qml:333:17: Non-existent attached object
Stopping network monitoring
Stopping background drive list polling
Cleaning up CacheManager
CacheManager destructor: cleaning up background thread
CacheManager destructor: cleanup complete
```

on KDE Plasma

### Steps to reproduce

`$ nix-shell -p rpi-imager`
`$ rpi-imager`

### Expected behaviour

Startup works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`
```


### Notify maintainers

@ymarkus 
@anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529793
