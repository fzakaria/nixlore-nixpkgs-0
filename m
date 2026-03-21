From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super: 0.2.0 -> 0.3.0
Date: Sat, 21 Mar 2026 08:27:59 +0000
Message-ID: <501827.c4102837026@nixpkgs.nixlore.dev>
In-Reply-To: <501827@nixpkgs.nixlore.dev>
References: <501827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501827#issuecomment-4102837026
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BREAKING CHANGE
> 
> With the advance of the BSUP format to v2, super will no longer read BSUP v1 format as input. There is currently no backward compatibility in super for reading BSUP v1 inputs. If you have valuable saved BSUP v1 files that you cannot easily regenerate into v2 from their original sources, please speak up on [community Slack](https://www.brimdata.io/join-slack/) or [open an issue](https://github.com/brimdata/super/issues) for assistance.

The change log mentions some breaking changes but since super is in beta anyways and only in the `unstable` branches I think it's fine merging this.
