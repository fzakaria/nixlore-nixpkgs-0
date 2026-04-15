From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.6.0 -> 6.7.0
Date: Wed, 15 Apr 2026 17:08:39 +0000
Message-ID: <509094.c4253996386@nixpkgs.nixlore.dev>
In-Reply-To: <509094@nixpkgs.nixlore.dev>
References: <509094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509094#issuecomment-4253996386
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.twisted` has known failing tests on Darwin, fixed in staging (see, e.g. #500926) and which affects multiple other packages.

```
┃       ┌─ ⏸ python3.12-playwright-1.58.0 waiting for 1 ⚠
┃       ├─ ⏸ python3.12-pyee-13.0.0 waiting for 1 ⚠
┃       │              ┌─ ⏸ python3.12-jupyter-lsp-2.3.0 waiting for 1 ⚠
┃       │           ┌─ ⏸ python3.12-jupyterlab-4.5.3
┃       │           ├─ ⏸ python3.12-notebook-shim-0.2.4 waiting for 1 ⚠
┃       │           │        ┌─ ⚠ python3.12-twisted-25.5.0 failed with exit code 1 after ⏱ 6m33s in installCheckPhase
┃       │           │     ┌─ ⏸ python3.12-prometheus-client-0.24.1
┃       │           │  ┌─ ⏸ python3.12-jupyter-server-2.17.0
┃       │           ├─ ⏸ python3.12-jupyterlab-server-2.28.0
┃       │        ┌─ ⏸ python3.12-notebook-7.5.3
┃       │     ┌─ ⏸ python3.12-jupyter-1.1.1
┃       │  ┌─ ⏸ python3.12-pydeck-0.9.1
┃       ├─ ⏸ python3.12-streamlit-1.55.0
┃    ┌─ ⏸ aider-chat-playwright-browser-help-bedrock-0.86.1
```
