From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Fri, 07 Nov 2025 17:41:26 +0000
Message-ID: <451760.c3503876562@nixpkgs.nixlore.dev>
In-Reply-To: <451760@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#issuecomment-3503876562
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a build failure still:
```
       Last 25 log lines:
       > adding 'esphome/dashboard/status/mqtt.py'
       > adding 'esphome/dashboard/status/ping.py'
       > adding 'esphome/dashboard/util/__init__.py'
       > adding 'esphome/dashboard/util/itertools.py'
       > adding 'esphome/dashboard/util/password.py'
       > adding 'esphome/dashboard/util/subprocess.py'
       > adding 'esphome/dashboard/util/text.py'
       > adding 'esphome-2025.10.4.dist-info/licenses/LICENSE'
       > adding 'esphome-2025.10.4.dist-info/METADATA'
       > adding 'esphome-2025.10.4.dist-info/WHEEL'
       > adding 'esphome-2025.10.4.dist-info/entry_points.txt'
       > adding 'esphome-2025.10.4.dist-info/top_level.txt'
       > adding 'esphome-2025.10.4.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built esphome-2025.10.4-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/esphome-2025.10.4...OK
       > Repacking wheel as ./esphome-2025.10.4-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for esphome-2025.10.4-py3-none-any.whl
       >   - kconfiglib not installed
       For full logs, run:
```

I'll check whether I can make sense of that test :+1:
