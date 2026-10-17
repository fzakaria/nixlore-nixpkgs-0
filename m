From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: 2.1.0 -> 3.7.4
Date: Sat, 17 Oct 2026 02:20:00 +0000
Message-ID: <575069.c6228426566@nixpkgs.nixlore.dev>
In-Reply-To: <575069@nixpkgs.nixlore.dev>
References: <575069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575069#issuecomment-6228426566
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works much better now:
```console
[nix-shell:~/.cache/nixpkgs-review/pr-575069-6]$ results/pgsql-tools-x86_64-linux/bin/ossdbtoolsservice_main --help
usage: ossdbtoolsservice_main [-h] [--parent-pid PARENT_PID] [--generate-markdown] [--input INPUT] [--enable-remote-debugging [ENABLE_REMOTE_DEBUGGING]] [--enable-remote-debugging-wait [ENABLE_REMOTE_DEBUGGING_WAIT]] [--log-file LOG_FILE] [--log-dir LOG_DIR]
                              [--provider PROVIDER] [--record-messages-to-file RECORD_MESSAGES_TO_FILE] [--recorder-autosave-seconds RECORDER_AUTOSAVE_SECONDS] [--log-level LOG_LEVEL] [--application-name APPLICATION_NAME] [--data-path DATA_PATH]
                              [--enable-sql-authentication-provider] [--instrumentation-key INSTRUMENTATION_KEY] [--mcp-mode {vscode-extension}] [--vscode-flavor VSCODE_FLAVOR] [--mcp-instrumentation-key MCP_INSTRUMENTATION_KEY]
                              [--startup-correlation-id STARTUP_CORRELATION_ID] [--vscode-machine-id VSCODE_MACHINE_ID] [--vscode-session-id VSCODE_SESSION_ID] [--vscode-extension-version VSCODE_EXTENSION_VERSION] [--vscode-version VSCODE_VERSION]
```
