From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Sun, 27 Sep 2026 23:02:56 +0000
Message-ID: <510073.c5860651816@nixpkgs.nixlore.dev>
In-Reply-To: <510073@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#issuecomment-5860651816
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Skyb0rg007 I agree with your comments. Some tests need to be disabled until upstream fix it - I'll raise this when I return to the office.

As for the other comments, I think we can solve a majority by using VM tests. This is something now being worked on. I will also get the same done in the `buildstream-plugins-community` and for BuildStream itself, so we're not relying on disabling `/dev/fuse` in BuildBox, which is abnormal. A new PR will be opened to add a VM test to `buildstream-plugins` and linked to this PR.
