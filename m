From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: add policy option
Date: Sun, 01 Mar 2026 05:39:51 +0000
Message-ID: <480362.c3979188994@nixpkgs.nixlore.dev>
In-Reply-To: <480362@nixpkgs.nixlore.dev>
References: <480362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480362#issuecomment-3979188994
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where is that being used? Am I missing something?

This option is for configuring system-wide policies for the program - see the option description! :)

Here's a snippet for testing!

```nix
{
  vscode = {
    enable = true;
                                              
    policies = {
      "DisableTelemetry" = true;
      "TelemetryLevel" = "off";
      "UpdateMode" = "none";
    };
  };
}
```
