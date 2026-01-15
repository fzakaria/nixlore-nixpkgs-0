From: "T0PSH31F" <T0PSH31F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: html-xml-utils
Date: Thu, 15 Jan 2026 18:56:46 +0000
Message-ID: <480448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480448
X-GitHub-Login: T0PSH31F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

0.kind: build failure

`html-xml-utils` fails to build with GCC 15 due to function declaration type conflict.
Related to #475479 (GCC 15 tracking issue).

## Error
dtd.hash:117:1: error: conflicting types for 'lookup_element'

## Steps to reproduce
nix build nixpkgs#html-xml-utils

## Impact
Breaks justchokingaround's lobster and jerry packages. Probably other's as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480448
