From: "Lang-Qiu" <Lang-Qiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add docstring to public function 'ninja'
Date: Sat, 06 Jun 2026 19:50:27 +0000
Message-ID: <528923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528923
X-GitHub-Login: Lang-Qiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem Background
The public function `ninja` in the stub module was missing a docstring, which could lead to reduced code readability and incomplete documentation. This makes it harder for users and developers to understand the function's purpose at a glance.

## Changes Made
Added a docstring to the `ninja` function to clearly describe its functionality as running the ninja build system with command-line arguments. This improves code clarity and aligns with Python best practices for documenting public APIs.

## Verification
The change is purely documentary and does not affect the code's external behavior or API. Verified by reviewing the added docstring for accuracy and ensuring it matches the function's implementation. No functional tests are required as this is a non-functional update.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528923
base-commit: a292eade0eaad990860123315ffc7ccbe0936034
