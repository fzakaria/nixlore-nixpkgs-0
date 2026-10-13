From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: prefer caller mpv for PATH fallback
Date: Tue, 13 Oct 2026 20:11:54 +0000
Message-ID: <573643.r5509364535@nixpkgs.nixlore.dev>
In-Reply-To: <573643@nixpkgs.nixlore.dev>
References: <573643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573643#pullrequestreview-5509364535
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a bad idea. For one it is impure, for two it makes debugging harder if something breaks, for three you are now just picking up whatever junk is on the users' PATH. What is the actual motivation for this?
