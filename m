From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: reference allowGoReference from finalAttrs
Date: Thu, 11 Sep 2025 01:56:01 +0000
Message-ID: <441836.c3277093633@nixpkgs.nixlore.dev>
In-Reply-To: <441836@nixpkgs.nixlore.dev>
References: <441836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441836#issuecomment-3277093633
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!note]
> To reduce rebuilds, I got the following nixpkgs-review using `nixpkgs-review rev HEAD --branch $(git merge-base origin/master origin/staging)`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package wails --package operator-sdk --package gox --package go-licenses --package revive --package tinygo --package singularity --package gow --package pet --package gotools --package gocode-gomod --package ignite-cli --package apptainer --package go-critic --package cobra-cli --package ineffassign --package fork-cleaner --package pushup --package goatcounter --package kubebuilder --package golint --package terraform-plugin-docs --package go-toml`
Commit: `1fa17f4fa34ff00147ac23dd0679b456646987c1`

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- apptainer
- cobra-cli
- fork-cleaner
- go-critic
- go-licenses
- go-toml
- goatcounter
- gocode-gomod
- golint
- gotools
- gow
- gox
- ignite-cli
- ineffassign
- kubebuilder
- operator-sdk
- pet
- pushup
- revive
- singularity
- terraform-plugin-docs
- tinygo
- wails
