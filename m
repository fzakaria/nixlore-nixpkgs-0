From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: additional CLI Flags, added license config
Date: Mon, 23 Feb 2026 08:27:26 +0000
Message-ID: <493135.c3943330202@nixpkgs.nixlore.dev>
In-Reply-To: <493135@nixpkgs.nixlore.dev>
References: <493135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493135#issuecomment-3943330202
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These flags are directly reverse engineered from the Burpsuite Source Code, this is the full CLI Flag List:
```
--help: Prints the help message and exits.
--version: Prints version details and exits.
--eula-serial-version: Prints the EULA serial version (always 10) and exits.
--eula-content: Prints the EULA content and exits.
--noextensions / disable-extensions: Prevents loading of extensions on startup.
--diagnostics: Prints diagnostic information.
--usedefaults / use-defaults: Starts with default settings.
--collaborator-server: Runs Burp in Collaborator server mode.
--collaborator-config: Specifies the Collaborator server configuration file (defaults to collaborator.config).
--data-dir: Specifies the data directory for Burp.
--project-file: Opens the specified project file (creates it if it does not exist).
--temporary-project: Opens a temporary project.
--use-default-project-settings: Starts with default project settings.
--developer-extension-class-name: Loads a locally-developed extension from the classpath.
--config-file: Loads the specified project configuration file(s); can be repeated.
--user-config-file: Loads the specified user configuration file(s); can be repeated.
--auto-repair: Automatically repairs a corrupted project file specified by --project-file.
--unpause-spider-and-scanner: Does not pause the Spider and Scanner when opening an existing project.
--trust-project: Trusts the project file.
--disable-auto-update: Suppresses auto update behavior.
--disable-check-for-updates-dialog: Suppresses update check dialog on startup.
--i-accept-the-license-agreement: Accepts the end-user license agreement.
--update-channel: Specifies the update channel.
--execution-mode: Specifies the operation mode for Burp (desktop, enterprise-server, or enterprise-agent).
--suppress-jre-check: Suppresses Burp's check for tested JRE versions.
```
