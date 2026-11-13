From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nixos/gotenberg: disable the OpenTelemetry exporters by default
Date: Fri, 13 Nov 2026 17:16:33 +0000
Message-ID: <578405.c6859895330@nixpkgs.nixlore.dev>
In-Reply-To: <578405@nixpkgs.nixlore.dev>
References: <578405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578405#issuecomment-6859895330
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #587767, 26.05 gets Gotenberg 8.40.0, which no longer exports telemetry by default (gotenberg/gotenberg#1643), so this module change is no longer needed. Closing.
