From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.10.5 -> 4.11.1
Date: Thu, 12 Mar 2026 10:32:40 +0000
Message-ID: <498877.c4045648154@nixpkgs.nixlore.dev>
In-Reply-To: <498877@nixpkgs.nixlore.dev>
References: <498877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498877#issuecomment-4045648154
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like even with WebRTC support enabled in WebKit, WebRTC support on Linux [is not enabled in tauri](https://github.com/tauri-apps/wry/issues/85). There [is a comment](https://github.com/orgs/tauri-apps/discussions/8426#discussioncomment-8268622) showing how it can be made work but it requires extensive patching of the [wry](https://github.com/tauri-apps/wry/) project.
