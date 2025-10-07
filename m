From: "dmit" <dmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Tue, 07 Oct 2025 18:35:45 +0000
Message-ID: <445447.c3378116509@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3378116509
X-GitHub-Login: dmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shotcut` is affected.

If I'm seeing this right, merging #421788 should be enough to fix it, since [upstream](https://github.com/mltframework/shotcut/commit/b19ad2c9e1fe0b7f481c2632b5807402280dd52b) is currently at `cmake_minimum_required(VERSION 3.12...3.31)`.
