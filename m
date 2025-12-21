From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: init at 0.4.0
Date: Sun, 21 Dec 2025 21:14:04 +0000
Message-ID: <472964.c3679494952@nixpkgs.nixlore.dev>
In-Reply-To: <472964@nixpkgs.nixlore.dev>
References: <472964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472964#issuecomment-3679494952
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those changes have been made, I had to use wrapProgram instead so it has vulkan-loader library available in the environment, as far as I can tell that is the standard way to do this but let me know if there is a better way.
