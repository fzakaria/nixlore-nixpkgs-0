From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Fri, 20 Feb 2026 20:48:15 +0000
Message-ID: <468728.c3937091364@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3937091364
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the following version ([stremio-linux-shell: init at 1.0.0-beta.13]. However, just like my previous experience on January 14 (see my comment above) launching this newer version of stremio still causes my PC to crash. I am then forced to reboot my PC to get back into NixOS unstable.  I am referring to https://github.com/NixOS/nixpkgs/pull/468728/commits/8a0debedb2cc83786fbf0c9d92d68f119eccd9d8

And here is the output of RUST_BACKTRACE=full stremio when I get lucky and my PC does not crash:

`⋉ RUST_BACKTRACE=full stremio 
2026-02-20T20:51:45.294891Z  INFO winit::platform_impl::linux::x11::window: Guessed window scale factor: 2
(node:348623) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buf.
(Use `node --trace-deprecation ...` to show where the warning was created)
(node:348623) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications..
(node:348623) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please use Object.assign() instead.
(node:348623) [DEP0176] DeprecationWarning: fs.X_OK is deprecated, use fs.constants.X_OK instead
(node:348623) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
Failed to convert IpcEvent to IpcMessageRequest: Unknown method
[348621:348676:0220/215150.160745:ERROR:google_apis/gcm/engine/mcs_client.cc:700]   Error code: 401  Error message: Authentication Failed: t
[348621:348676:0220/215150.160758:ERROR:google_apis/gcm/engine/mcs_client.cc:702] Failed to log in to GCM, resetting connection.
[348621:348676:0220/215150.551767:ERROR:google_apis/gcm/engine/registration_request.cc:292] Registration response error message: DEPRECATEDT`
