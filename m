From: "Gemefoll" <Gemefoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maptool: white screen when opened
Date: Thu, 23 Jul 2026 13:19:57 +0000
Message-ID: <544857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544857
X-GitHub-Login: Gemefoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I opened maptool, it shows only white window

### Steps to reproduce

1. install maptool
2. Start it

### Expected behaviour

Non white screen

### Screenshots

https://github.com/user-attachments/assets/731fd4b2-8246-4914-8d9d-9374942fd334

### Relevant log output
```console
2026-07-23T13:17:27.643497817Z main WARN The use of package scanning to locate Log4j plugins is deprecated.
Please remove the `packages` attribute from your configuration file.
See https://logging.apache.org/log4j/2.x/faq.html#package-scanning for details.
2026-07-23T13:17:27.656875039Z main WARN Some custom `Core` Log4j plugins are not properly registered:
	net.rptools.maptool.client.ui.logger.JTextAreaAppender
Please consider reporting this to the maintainers of these plugins.
See https://logging.apache.org/log4j/2.x/manual/plugins.html#plugin-registry for details.
2026-07-23T13:17:27.722126988Z main INFO Starting configuration XmlConfiguration[location=jar:file:/nix/store/0zd8aisfc2g73h5j8z5mwh9mwlgczl6x-maptool-1.18.6/share/maptool/MapTool.jar!/log4j2.xml, lastModified=1970-01-01T00:00:01Z]...
2026-07-23T13:17:27.722277630Z main INFO Start watching for changes to jar:file:/nix/store/0zd8aisfc2g73h5j8z5mwh9mwlgczl6x-maptool-1.18.6/share/maptool/MapTool.jar!/log4j2.xml every 0 seconds
2026-07-23T13:17:27.722408819Z main INFO Configuration XmlConfiguration[location=jar:file:/nix/store/0zd8aisfc2g73h5j8z5mwh9mwlgczl6x-maptool-1.18.6/share/maptool/MapTool.jar!/log4j2.xml, lastModified=1970-01-01T00:00:01Z] started.
2026-07-23T13:17:27.723828428Z main INFO Stopping configuration org.apache.logging.log4j.core.config.DefaultConfiguration@49b0b76...
2026-07-23T13:17:27.724069595Z main INFO Configuration org.apache.logging.log4j.core.config.DefaultConfiguration@49b0b76 stopped.
2026-07-23T13:17:28.048853581Z main INFO Registered Log4j as the java.util.logging.LogManager.
16:17:28.275 (MapTool.java:1514) [main] INFO  - ********************************************************************************
16:17:28.277 (MapTool.java:1515) [main] INFO  - **                                                                            **
16:17:28.277 (MapTool.java:1516) [main] INFO  - **                              MapTool Started!                              **
16:17:28.277 (MapTool.java:1517) [main] INFO  - **                                                                            **
16:17:28.277 (MapTool.java:1518) [main] INFO  - ********************************************************************************
16:17:28.278 (MapTool.java:1519) [main] INFO  - Logging to: /home/gemefoll/.maptool/logs/maptool.log
16:17:28.278 (MapTool.java:1540) [main] INFO  - getting MapTool version from manifest: 1.18.6
16:17:28.278 (MapTool.java:1545) [main] INFO  - getting MapTool vendor from manifest:  RPTools
16:17:28.296 (MapTool.java:1624) [main] INFO  - MapTool version: 1.18.6
16:17:28.296 (MapTool.java:1627) [main] INFO  - MapTool vendor: RPTools
16:17:28.305 (LoggingProviderImpl.java:274) [main] WARN  - Unsupported JavaFX configuration: classes were loaded from unnamed module @188715b5
16:17:29.719 (MapToolFrame.java:2079) [AWT-EventQueue-0] INFO  - Removing the F10 key from the menuBar's InputMap; it did exist
16:17:30.058 (ChatAutoSave.java:105) [AWT-EventQueue-0] INFO  - Starting the countdown again
2026-07-23T13:17:33.536069740Z pool-2-thread-1 INFO Stopping configuration XmlConfiguration[location=jar:file:/nix/store/0zd8aisfc2g73h5j8z5mwh9mwlgczl6x-maptool-1.18.6/share/maptool/MapTool.jar!/log4j2.xml, lastModified=1970-01-01T00:00:01Z]...
2026-07-23T13:17:33.536651274Z pool-2-thread-1 INFO Configuration XmlConfiguration[location=jar:file:/nix/store/0zd8aisfc2g73h5j8z5mwh9mwlgczl6x-maptool-1.18.6/share/maptool/MapTool.jar!/log4j2.xml, lastModified=1970-01-01T00:00:01Z] stopped.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

### Notify maintainers

@rhendric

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544857
