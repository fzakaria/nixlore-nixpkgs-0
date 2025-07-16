From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JDK: Nixpkgs JDK metadata "dashboard" utility
Date: Wed, 16 Jul 2025 18:00:47 +0000
Message-ID: <425860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425860
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Java/JDK maintainers for Nixpkgs are currently struggling to keep the various JDK package in Nixpkgs up-to-date. Hopefully, we will have more maintainers in the future, but there are also things we can do to automate the process, including:

1. Create a utility that reports the status of all JDK packages within Nixpkgs. This would include the short and long descriptions, the current versions of each package, which ones are EOL, source provenance, who the maintainer(s) are, etc.
2. Create a separate and/or integrated utility that can list the latest available upstream releases of each JDK. We currently have some partially implemented updaters that are specific to particular JDK packages, but we don't have a single utility that can find the latests versions of all Nixpkgs JDKs. This may be possible by using something like [Disco](https://github.com/foojayio/discoapi).
3. Automated tools to (GitHub actions) to automatically generate PRs to update to newer versions.

This issue is about step 1. I've started work on a `jdk-dashboard.nix` script as a proof-of-concept but it is currently extremely limited, but I will make a draft PR for it within the next few days. This issue can serve as a tracking issue and a place to collect ideas and suggestions from other Nixpkgs contributors. If anyone knows of anything that already exists that might help, please comment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425860
