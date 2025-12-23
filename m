From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonnmotion: point 404ing src at live url, modernize
Date: Tue, 23 Dec 2025 03:32:12 +0000
Message-ID: <472870.c3684955372@nixpkgs.nixlore.dev>
In-Reply-To: <472870@nixpkgs.nixlore.dev>
References: <472870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472870#issuecomment-3684955372
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472870
- Attribute: `bonnmotion`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).bonnmotion.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/c4mpcb6fmjranc6cxagia275n27cq2al-source.drv
building '/nix/store/c4mpcb6fmjranc6cxagia275n27cq2al-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://bonnmotion.sys.cs.uos.de/src/bonnmotion-3.0.1.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100  4670k 100  4670k   0     0  1650k     0   0:00:02  0:00:02 --:--:--  1650k
source> unpacking source archive /build/bonnmotion-3.0.1.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).bonnmotion'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
bonnmotion> 7 warnings
bonnmotion>  done.
bonnmotion> Compiling SPPXml.java ... done.
bonnmotion> Compiling DatabaseInfos.java ... done.
bonnmotion> Compiling SQLHelper.java ... done.
bonnmotion> Compiling Writer_MySQL.java ...Note: ./edu/bonn/cs/iv/bonnmotion/apps/sql/Writer_MySQL.java uses or overrides a deprecated API.
bonnmotion> Note: Recompile with -Xlint:deprecation for details.
bonnmotion>  done.
bonnmotion> Compiling AverageSpeed.java ... done.
bonnmotion> Compiling LongestLinkMetrics.java ... done.
bonnmotion> Compiling Statistics.java ..../edu/bonn/cs/iv/bonnmotion/apps/Statistics.java:427: warning: [removal] Integer(int) in Integer has been deprecated and marked for removal
bonnmotion>                     Integer ooidx = new Integer(i);
bonnmotion>                                     ^
bonnmotion> ./edu/bonn/cs/iv/bonnmotion/apps/Statistics.java:656: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                                             linkDurations.addElement(new Double(tConn));
bonnmotion>                                                                      ^
bonnmotion> ./edu/bonn/cs/iv/graph/Graph.java:228: warning: [removal] Integer(int) in Integer has been deprecated and marked for removal
bonnmotion>             bcc.addElement(new Integer(s));
bonnmotion>                            ^
bonnmotion> ./edu/bonn/cs/iv/graph/Graph.java:249: warning: [removal] Integer(int) in Integer has been deprecated and marked for removal
bonnmotion>                                             bcc.addElement(new Integer(w));
bonnmotion>                                                            ^
bonnmotion> 4 warnings
bonnmotion>  done.
bonnmotion> Compiling TheONEFile.java ... done.
bonnmotion> Compiling Visplot.java ... done.
bonnmotion> Compiling WiseML.java ..../edu/bonn/cs/iv/bonnmotion/apps/WiseML.java:403: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                 final int value = new Double(_value).intValue();
bonnmotion>                                   ^
bonnmotion> 1 warning
bonnmotion>  done.
bonnmotion> Compiling GroupNode.java ... done.
bonnmotion> Compiling Boundless.java ... done.
bonnmotion> Compiling ChainScenario.java ..../edu/bonn/cs/iv/bonnmotion/models/ChainScenario.java:185: warning: [removal] Integer(int) in Integer has been deprecated and marked for removal
bonnmotion>                     Object[] cParam = { sArgs, s_old, new Integer(mode)};
bonnmotion>                                                       ^
bonnmotion> 1 warning
bonnmotion>  done.
bonnmotion> Compiling Column.java ... done.
bonnmotion> Compiling GaussMarkov.java ... done.
bonnmotion> Compiling ManhattanGrid.java ... done.
bonnmotion> Compiling MSLAW.java ..../edu/bonn/cs/iv/bonnmotion/models/slaw/SLAWBase.java:147: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                         temp.add(new Double(stabrnd_result[i]));
bonnmotion>                                  ^
bonnmotion> 1 warning
bonnmotion>  done.
bonnmotion> Compiling Nomadic.java ... done.
bonnmotion> Compiling OriginalGaussMarkov.java ... done.
bonnmotion> Compiling ProbRandomWalk.java ... done.
bonnmotion> Compiling Pursue.java ... done.
bonnmotion> Compiling RandomDirection.java ... done.
bonnmotion> Compiling RandomStreet.java ... done.
bonnmotion> Compiling RandomWalk.java ... done.
bonnmotion> Compiling RandomWaypoint.java ... done.
bonnmotion> Compiling RPGM.java ... done.
bonnmotion> Compiling SLAW.java ... done.
bonnmotion> Compiling Initialize.java ... done.
bonnmotion> Compiling Static.java ... done.
bonnmotion> Compiling StaticDrift.java ... done.
bonnmotion> Compiling SteadyStateRandomWaypoint.java ... done.
bonnmotion> Compiling SWIM.java ...Note: ./edu/bonn/cs/iv/bonnmotion/models/SWIM.java uses unchecked or unsafe operations.
bonnmotion> Note: Recompile with -Xlint:unchecked for details.
bonnmotion>  done.
bonnmotion> Compiling SettingsException.java ... done.
bonnmotion> Compiling TIMM_Dijkstra_Information.java ... done.
bonnmotion> Compiling TLW.java ..../edu/bonn/cs/iv/bonnmotion/models/TLW.java:135: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                         temp.add(new Double(stabrnd_result[i]));
bonnmotion>                                  ^
bonnmotion> ./edu/bonn/cs/iv/bonnmotion/models/TLW.java:160: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                         temp.add(new Double(stabrnd_result[i]));
bonnmotion>                                  ^
bonnmotion> 2 warnings
bonnmotion>  done.
bonnmotion> Compiling Function.java ... done.
bonnmotion> Compiling GeometricMeanCalculator.java ..../edu/bonn/cs/iv/util/GeometricMeanCalculator.java:74: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                     s.addElement(new Double(pp));
bonnmotion>                                  ^
bonnmotion> ./edu/bonn/cs/iv/util/GeometricMeanCalculator.java:84: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                     src.addElement(new Double(Math.pow(currentProduct, x)));
bonnmotion>                                    ^
bonnmotion> ./edu/bonn/cs/iv/util/GeometricMeanCalculator.java:90: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                     src.addElement(new Double(Math.pow(currentProduct, 1./(double)n)));
bonnmotion>                                    ^
bonnmotion> ./edu/bonn/cs/iv/util/GeometricMeanCalculator.java:120: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>                                     t.addElement(new Double(p));
bonnmotion>                                                  ^
bonnmotion> 4 warnings
bonnmotion>  done.
bonnmotion> Compiling SampleSet.java ..../edu/bonn/cs/iv/util/SampleSet.java:45: warning: [removal] Double(double) in Double has been deprecated and marked for removal
bonnmotion>             s.insertElementAt(new Double(val), getPos(val));
bonnmotion>                               ^
bonnmotion> 1 warning
bonnmotion>  done.
bonnmotion> done.
bonnmotion> 
bonnmotion> Running phase: fixupPhase
bonnmotion> shrinking RPATHs of ELF executables and libraries in /nix/store/psjl9xhbrwawvc8xzz75y0kwb0d1ga6r-bonnmotion-3.0.1
bonnmotion> checking for references to /build/ in /nix/store/psjl9xhbrwawvc8xzz75y0kwb0d1ga6r-bonnmotion-3.0.1...
bonnmotion> patching script interpreter paths in /nix/store/psjl9xhbrwawvc8xzz75y0kwb0d1ga6r-bonnmotion-3.0.1
bonnmotion> stripping (with command strip and flags -S -p) in  /nix/store/psjl9xhbrwawvc8xzz75y0kwb0d1ga6r-bonnmotion-3.0.1/bin
```
