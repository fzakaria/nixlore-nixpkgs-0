From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: enable cargo-nextest
Date: Sat, 10 Jan 2026 12:14:40 +0000
Message-ID: <478690.c3732538914@nixpkgs.nixlore.dev>
In-Reply-To: <478690@nixpkgs.nixlore.dev>
References: <478690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478690#issuecomment-3732538914
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this help reduce build time?

Not really, still takes an hour on my Linux desktop and two hours on my Macbook :smiling_face_with_tear: 

Most of the time is spent on compiling crates (for both the build and check phases), so actual test execution time doesn't have much room for improvement.
