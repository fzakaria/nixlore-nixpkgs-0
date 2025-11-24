From: "tomwrw" <tomwrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Mon, 24 Nov 2025 10:39:04 +0000
Message-ID: <464392.c3570058751@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3570058751
X-GitHub-Login: tomwrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here after rebuilding this morning. cosmic-greeter hangs on boot. Works fine on by build from the 17th which was beta6. If it helps I am running a 9070xt GPU.  If I drop in to a terminal and try to run cosmic-greeter from command line, I get the following:

```
The application panicked (crashed).
Message: Create event loop: NotSupported(NotSupportedError { reason: "neither WAYLAND_DISPLAY nor WAYLAND_SOCKET nor DISPLAY is set." })
Location: /build/cosmic-greeter-1.0.0-beta.6-vendor/iced_winit-0.14.0-dev/src/program.rs:185
```
