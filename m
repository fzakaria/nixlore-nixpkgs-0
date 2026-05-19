From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle mitm: support jars built from source as dependencies
Date: Tue, 19 May 2026 09:29:24 +0000
Message-ID: <521882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521882
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #508274. See discussion in #521111.

Currently, nixpkgs's gradle build system (backed by mitm-cache) can only resolve deps by downloading pre-built jars from the internet. It has no way to substitute a jar that was built from source within nixpkgs instead.
This means that even if a dep of a gradle-based package (e.g. junit or gradle itself) is packaged from source in nixpkgs, there's no way to wire it in.

Being able to use source-built jars as gradle deps would be a step toward more complete bootstrapping of gradle-based packages (including gradle itself, see #508274).

I'm not sure how hard this is to implement. Happy to help if someone can point me in the right direction.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521882
