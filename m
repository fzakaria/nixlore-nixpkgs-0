From: "hdhdn" <hdhdn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Security Alert] Exposed API key(s) detected: AWS Access Key
Date: Sat, 14 Mar 2026 01:54:44 +0000
Message-ID: <499729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499729
X-GitHub-Login: hdhdn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

An automated responsible-disclosure scan found pattern(s) matching the following API key type(s) in this file:

**https://github.com/NixOS/nixpkgs/blob/ca78f5e5d76a90eaf2e5d6f7c13407298e3eeccd/nixos/modules/services/misc/gitlab.nix**

### Keys detected

- **AWS Access Key** → revoke at https://console.aws.amazon.com/iam

### Recommended actions

1. **Revoke each key immediately** using the links above
2. **Remove the key(s) from the file** and commit the change
3. **Purge from git history** — keys remain accessible in old commits even after deletion. Use [`git filter-repo`](https://github.com/newren/git-filter-repo) or [BFG Repo Cleaner](https://rtyley.github.io/bfg-repo-cleaner/)
4. **Rotate any dependent services** that used these credentials

> This is an automated alert. No keys were tested, validated, or used in any way. If this is a false positive, please close this issue.

---
*Sent by a responsible disclosure scanner to help protect accidentally exposed credentials.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499729
