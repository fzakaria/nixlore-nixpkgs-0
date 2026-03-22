From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk11: 11.0.31+0 -> 11.0.31+1
Date: Sun, 22 Mar 2026 20:55:19 +0000
Message-ID: <502168.c4106970165@nixpkgs.nixlore.dev>
In-Reply-To: <502168@nixpkgs.nixlore.dev>
References: <502168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502168#issuecomment-4106970165
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out 11.0.31 hasn't been released yet. 11.0.31+0 - the version currently on main introduced in https://github.com/NixOS/nixpkgs/commit/2fb78891aeaa6255b279ec8ad93b826799d0cefa - is a pre-release version. It was introduced in order to address issues eith glibc. But instead of doing that we should have backported the fixes for glibc back to 11.0.30.

Closing this to see if we can make that work.
