From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Thu, 19 Feb 2026 02:18:35 +0000
Message-ID: <475019.rc2825364013@nixpkgs.nixlore.dev>
In-Reply-To: <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev> <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#discussion_r2825364013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/voxinput.nix b/nixos/modules/services/accessibility/voxinput.nix
> @@ -0,0 +1,74 @@
> [...]
> +        - `VOXINPUT_TRANSCRIPTION_MODEL`: Model to use (default: `whisper-1`).
> +        - `VOXINPUT_TRANSCRIPTION_TIMEOUT`: Timeout for transcription (default: `30s`).
> +        - `VOXINPUT_SHOW_STATUS`: Show desktop notifications (`yes`/`no`, default: `yes`).
> +        - `VOXINPUT_CAPTURE_DEVICE`: Audio device name.
> +        - `VOXINPUT_OUTPUT_FILE`: Path to write output instead of simulating keys.
> +        - You can also set VOXINPUT_API_KEY here if it is not being used for security (e.g. for tracking, preventing accidental requests), otherwise use the credentialsEnvFile
> +
> +        See <https://github.com/richiejp/VoxInput/tree/v0.8.0> for more details.

```suggestion
        See <https://github.com/richiejp/VoxInput#usage> for more details.
```
we probably forget updating this over time
