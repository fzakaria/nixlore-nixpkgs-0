From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 20 Sep 2025 13:48:10 +0000
Message-ID: <444636.c3314981352@nixpkgs.nixlore.dev>
In-Reply-To: <444636@nixpkgs.nixlore.dev>
References: <444636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444636#issuecomment-3314981352
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since the onnxruntime 1.22.2 update, was supposed to be fixed with the tensorflow 1.20.0 update, but that has been stuck.

Reason is a protobuf version mismatch.
