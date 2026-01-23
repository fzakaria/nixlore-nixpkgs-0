From: "mAbduqayum" <mAbduqayum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome: add symlink for google-chrome -> google-chrome-stable
Date: Fri, 23 Jan 2026 17:18:22 +0000
Message-ID: <483121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483121
X-GitHub-Login: mAbduqayum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `google-chrome` package only provides the `google-chrome-stable` binary, but not a `google-chrome` symlink which causes issues when other tools try to invoke `google-chrome`.


## Why

- Consistency with other distributions
- Some tools expect `google-chrome` to exist (scripts, automation tools, AI assistants...) 
- The `CHROME_EXECUTABLE` env var workaround shouldn't be necessary for common tooling

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483121
