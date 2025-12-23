From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Tue, 23 Dec 2025 16:14:54 +0000
Message-ID: <461604.c3687190436@nixpkgs.nixlore.dev>
In-Reply-To: <461604@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#issuecomment-3687190436
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps an argument (`withSwift`? `useSwift`?) that defaults to false, and only adds swift support if it is set to true, could address this concern?

fwiw, I think there was a miscommunication somewhere in here.

What you are describing here is how this PR worked previously, but I think [this](https://github.com/NixOS/nixpkgs/pull/461604#discussion_r2638107383) comment by Sandro got misinterpreted as a suggestion to get rid of the flag. That said, I disagree with the linked comment as a whole.
